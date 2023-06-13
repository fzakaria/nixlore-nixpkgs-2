From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvtop-amd: 3.0.1 -> 3.0.2
Date: Tue, 13 Jun 2023 08:41:38 +0000
Message-ID: <237489.r1476597860@nixpkgs.nixlore.dev>
In-Reply-To: <237489@nixpkgs.nixlore.dev>
References: <237489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237489#pullrequestreview-1476597860
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

nvtop-nvidia fails to build locally as well with
```
CMake Error at src/CMakeLists.txt:78 (message):
  libdrm not found; This library is required for AMDGPU and MSM support
```
This should not happen as we explicitly remove libdrm to make nvtop-nvidia nvidia only.
