From: "freemagma" <freemagma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudnn fails to download
Date: Wed, 30 Mar 2022 17:43:07 +0000
Message-ID: <166444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166444
X-GitHub-Login: freemagma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try something like `nix-shell -p cudnn` or even a more specific version like `nix-shell -p cudnn_8_3_cudatoolkit_11`, I find that the download fails. I can't tell if the URL is wrong/changed, or maybe its just temporarily down.

The error messages all look like this:
```
error: cannot download cudnn-11.2-linux-x64-v8.1.1.33.tgz from any mirror
error: builder for '/nix/store/kz9jvvl0v690rcydwql455008i7br2jr-cudnn-11.2-linux-x64-v8.1.1.33.tgz.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://developer.download.nvidia.com/compute/redist/cudnn/v8.1.1/cudnn-11.2-linux-x64-v8.1.1.33.tgz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   445    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download cudnn-11.2-linux-x64-v8.1.1.33.tgz from any mirror
       For full logs, run 'nix log /nix/store/kz9jvvl0v690rcydwql455008i7br2jr-cudnn-11.2-linux-x64-v8.1.1.33.tgz.drv'.
error: 1 dependencies of derivation '/nix/store/p1vzd1iyaih9qs0scsxxs3yag0ivba01-cudatoolkit-11.0-cudnn-8.1.1.drv' failed to build
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166444
