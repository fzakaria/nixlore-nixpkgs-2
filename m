From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Fri, 25 Sep 2020 18:51:53 +0000
Message-ID: <91674.c699096028@nixpkgs.nixlore.dev>
In-Reply-To: <91674@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#issuecomment-699096028
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get
```
[INFO:Zyn] setup_pugl()
libGL error: MESA-LOADER: failed to open radeonsi (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: radeonsi
Jack info message: Jack: JackClient::ClientNotify ref = 6 name = zynaddsubfx notify = 18
Jack info message: Jack: JackClient::ClientNotify ref = 6 name = zynaddsubfx notify = 18
libGL error: MESA-LOADER: failed to open radeonsi (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open swrast (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: swrast
X Error of failed request:  GLXBadContext
  Major opcode of failed request:  152 (GLX)
  Minor opcode of failed request:  6 (X_GLXIsDirect)
  Serial number of failed request:  55
  Current serial number in output stream:  54
```
I have  `services.xserver.videoDrivers = [ "amdgpu" ];` 
Not sure if this is related to packaging.
