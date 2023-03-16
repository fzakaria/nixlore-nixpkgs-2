From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_python3Packages.bcrypt_4.0.0_=E2=86=92_4.0.?= =?utf-8?q?1?=
Date: Thu, 16 Mar 2023 23:53:47 +0000
Message-ID: <221492.c1472909559@nixpkgs.nixlore.dev>
In-Reply-To: <221492@nixpkgs.nixlore.dev>
References: <221492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221492#issuecomment-1472909559
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on `nixos-unstable`.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.94, NixOS, 23.05 (Stoat), 23.05pre456418.d0d55259081`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

More build logs:

```
Successfully built homeassistant
Finished creating a wheel...
Finished executing pipBuildPhase
buildPhase completed in 34 seconds
installing
Executing pipInstallPhase
/build/homeassistant-2023.3.4/dist /build/homeassistant-2023.3.4
Processing ./homeassistant-2023.3.4-py3-none-any.whl
Requirement already satisfied: home-assistant-bluetooth==1.9.3 in /nix/store/xml1drmdr6c53jmjqz1g09g3c1gxxgy0-python3.10-home-assistant-bluetooth-1.9.3/lib/python3.10/site-packages (from homeassistant==2023.3.4) (1.9.3)
Requirement already satisfied: certifi>=2021.5.30 in /nix/store/8q5lb3q895iiahxwc9rz85cy88m4bjm5-python3.10-certifi-2022.12.07/lib/python3.10/site-packages (from homeassistant==2023.3.4) (2022.12.7)
Requirement already satisfied: jinja2==3.1.2 in /nix/store/000ikh8arjv0pg91hqh96r5wnjv4w0qd-python3.10-Jinja2-3.1.2/lib/python3.10/site-packages (from homeassistant==2023.3.4) (3.1.2)
Requirement already satisfied: atomicwrites-homeassistant==1.4.1 in /nix/store/wij00pwmg8pd9kybibba4hq1gi9zjrrg-python3.10-atomicwrites-homeassistant-1.4.1/lib/python3.10/site-packages (from homeassistant==2023.3.4) (1.4.1)
Requirement already satisfied: attrs==22.2.0 in /nix/store/sr8zvyxx7zifxpd3i6z3s07l0nifqvir-python3.10-attrs-22.2.0/lib/python3.10/site-packages (from homeassistant==2023.3.4) (22.2.0)
Requirement already satisfied: lru-dict==1.1.8 in /nix/store/33b5sx4srbl2ib8cc2c1hsmqyx7kajsq-python3.10-lru-dict-1.1.8/lib/python3.10/site-packages (from homeassistant==2023.3.4) (1.1.8)
Requirement already satisfied: pyOpenSSL==23.0.0 in /nix/store/2h19vz7v0x1v28zrlpajmpgj438r4cd0-python3.10-pyopenssl-23.0.0/lib/python3.10/site-packages (from homeassistant==2023.3.4) (23.0.0)
ERROR: Could not find a version that satisfies the requirement bcrypt==4.0.1 (from homeassistant) (from versions: none)
ERROR: No matching distribution found for bcrypt==4.0.1
```
