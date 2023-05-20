From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: composable_kernel, timing out on hydra
Date: Sat, 20 May 2023 10:31:01 +0000
Message-ID: <232988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232988
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Composable_kernel [is timing out on hydra after 10 hours](https://hydra.nixos.org/build/220351402), it seems like that the build is so large that 10 hours is not enough. I am not sure what the best solution is, extending the timer or building it with big-parallel.
### Build log

https://hydra.nixos.org/build/220351402/nixlog/1

### Notify maintainers

 @Madouura @Flakebi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232988
