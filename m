From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenmpt: 0.6.8 -> 0.6.9
Date: Wed, 08 Mar 2023 13:27:27 +0000
Message-ID: <219847.r1330668439@nixpkgs.nixlore.dev>
In-Reply-To: <219847@nixpkgs.nixlore.dev>
References: <219847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219847#pullrequestreview-1330668439
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changelog:
![image](https://user-images.githubusercontent.com/23431373/223718849-07d6472e-0922-4ba0-a02c-5cb4598b06fc.png)

- Darwin CI failures are timeouts/unrelated, builds fine on x86_64-darwin for me
- `audacious` on x86_64-linux and `ffmpeg-full` on x86_64-darwin work & sound fine

LGTM.

---

Backporting to stable:
- Security / Patch updates
  - this is a patch update
- Version updates which include new functionality (but no breaking changes)
  - upstream supports several minor versions in parallel, ~ semver
![image](https://user-images.githubusercontent.com/23431373/223724768-69b6a5a3-6348-47ab-804e-b676625e5917.png)
  - unstable and 22.11 are currently on the same minor version
  - patch update so not expecting backwards-incompatible changes

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
