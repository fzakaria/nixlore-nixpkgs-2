From: "aureliojargas" <aureliojargas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.09] txt2tags: fix broken download URL
Date: Thu, 21 Jan 2021 22:05:43 +0000
Message-ID: <110396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110396
X-GitHub-Login: aureliojargas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Google Code is not accessible for some time now.
The txt2tags project has moved to GitHub.


###### Motivation for this change

The download URL is broken.

###### Things done

- Checked which is the current URL for txt2tags-2.6 in https://txt2tags.org/download.html

- Downloaded the `tgz` and run `sha256sum` to get the hash:

    ```console
    $ sha256sum txt2tags-2.6.tgz 
    601467d7860f3cfb3d48050707c6277ff3ceb22fa7be4f5bd968de540ac5b05c  txt2tags-2.6.tgz
    ```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110396
base-commit: 2eaeea7983d96469b61a0bf6e97ece9b4f78f966
