From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatext: init at 1.111.0
Date: Sat, 05 Sep 2020 14:12:18 +0000
Message-ID: <97063.c687616803@nixpkgs.nixlore.dev>
In-Reply-To: <97063@nixpkgs.nixlore.dev>
References: <97063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97063#issuecomment-687616803
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It works, after you configure the "pylib__linux" option

Before build, I set full path to `libpython3.so` in https://github.com/Alexey-T/CudaText/blob/3cbe36fb8aa3ee67262fc6079335259c0589edeb/app/proc_globdata.pas#L976
Am I right that after that it's not needed to specify full path in `settings_default`?
```sh
$ grep "\"pylib__linux\":" result/share/cudatext/settings_default/default.json
  "pylib__linux": "libpython3.so",
```
