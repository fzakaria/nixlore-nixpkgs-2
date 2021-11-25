From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSUserEnvBubblewrap: mount vulkan ICDs
Date: Thu, 25 Nov 2021 22:33:44 +0000
Message-ID: <135024.c979501067@nixpkgs.nixlore.dev>
In-Reply-To: <135024@nixpkgs.nixlore.dev>
References: <135024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135024#issuecomment-979501067
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems this is already the case:

```
[nix-shell:/home/jon/projects/nixpkgs]$ steam-run bash
(nix-shell) [14:32:55] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ cat /run/opengl-driver/share/vulkan/icd.d/nvidia_icd.json
{
    "file_format_version" : "1.0.0",
    "ICD": {
        "library_path": "/nix/store/spvqmp94b0i8wvbc3jr8bfj5lsr8i5yr-nvidia-x11-495.44-5.4.160/lib/libGLX_nvidia.so.0",
        "api_version" : "1.2.186"
    }
}
```
