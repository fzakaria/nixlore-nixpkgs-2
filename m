From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 6.1.30 -> 6.1.34
Date: Fri, 03 Jun 2022 12:19:36 +0000
Message-ID: <175507.c1145905840@nixpkgs.nixlore.dev>
In-Reply-To: <175507@nixpkgs.nixlore.dev>
References: <175507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175507#issuecomment-1145905840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relevant lines

```
[01m[K../drivers/i2c/busses/i2c-nct6775.c:[m[K In function '[01m[Knct6775_access[m[K':
[01m[K../drivers/i2c/busses/i2c-nct6775.c:221:39:[m[K [01;31m[Kerror: [m[Kthis statement may fall through [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-fallthrough=-Werror=implicit-fallthrough=]8;;[m[K]
  221 |                         [01;31m[Ktmp_data.byte = data->byte[m[K;
      |                         [01;31m[K~~~~~~~~~~~~~~^~~~~~~~~~~~[m[K
[01m[K../drivers/i2c/busses/i2c-nct6775.c:222:17:[m[K [01;36m[Knote: [m[Khere
  222 |                 [01;36m[Kcase[m[K I2C_SMBUS_BYTE:
      |                 [01;36m[K^~~~[m[K
  CC [M]  drivers/usb/cdns3/cdns3-plat.o
cc1: all warnings being treated as errors
make[3]: *** [../scripts/Makefile.build:288: drivers/i2c/busses/i2c-nct6775.o] Error 1
make[2]: *** [../scripts/Makefile.build:550: drivers/i2c/busses] Error 2
make[1]: *** [../scripts/Makefile.build:550: drivers/i2c] Error 2
make[1]: *** Waiting for unfinished jobs....
```
