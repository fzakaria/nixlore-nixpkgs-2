From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-x11: 460.67 -> 460.73.01
Date: Fri, 16 Apr 2021 09:41:25 +0000
Message-ID: <119601.c821055036@nixpkgs.nixlore.dev>
In-Reply-To: <119601@nixpkgs.nixlore.dev>
References: <119601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119601#issuecomment-821055036
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119601` at e4f3e9b0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.nvidia_x11
- linuxPackages_hardkernel_4_14.nvidia_x11
- linuxPackages_hardkernel_latest.nvidia_x11
- linuxPackages_latest-libre.nvidia_x11

  20 packages failed to build:

- bumblebee <https://gist.github.com/8e179afab7763fd1519e4aaf0c1c6bc3>
- geekbench <https://gist.github.com/fc5577ce9d0e87a7d546673515277683>
- linuxPackages.nvidia_x11 <https://gist.github.com/f7edd47572fff9259f87068b46cc31fe> (linuxPackages_5_10.nvidia_x11)
- linuxPackages_4_14.nvidia_x11 <https://gist.github.com/a907fcaecd2977e0669f90dc06264946>
- linuxPackages_4_19.nvidia_x11 <https://gist.github.com/261e6f57375dea939eb2a5c8831b95c8>
- linuxPackages_4_4.nvidia_x11 <https://gist.github.com/d3627abed9960b11bac19b88874d01cc>
- linuxPackages_4_9.nvidia_x11 <https://gist.github.com/e34d1116bbfdbaa7beaf9f385059f51a>
- linuxPackages_5_11.nvidia_x11 <https://gist.github.com/bfad0a4ec76ea2288ace417756d5aaba> (linuxPackages_latest.nvidia_x11)
- linuxPackages_5_4.nvidia_x11 <https://gist.github.com/fb840f39bac9e2e41efaaae2fb784f69>
- linuxPackages_hardened.nvidia_x11 <https://gist.github.com/45a2af5028af36347bd5823c807d4d57>
- linuxPackages_latest_hardened.nvidia_x11 <https://gist.github.com/7ce0d50b63b6a7bc0a7954c842cd463d>
- linuxPackages_latest_xen_dom0.nvidia_x11 <https://gist.github.com/b69a8ed81e643060f5087d927d1f4c82>
- linuxPackages_latest_xen_dom0_hardened.nvidia_x11 <https://gist.github.com/3206142bed828be135238d314eb042ad>
- linuxPackages_lqx.nvidia_x11 <https://gist.github.com/950bf0274028ffc16af6caff2e208331>
- linuxPackages_testing_bcachefs.nvidia_x11 <https://gist.github.com/beb984a9dc64f9cc7f3931a6e30f4d38>
- linuxPackages_xanmod.nvidia_x11 <https://gist.github.com/e199e925df420bbee4dad3e90ad96301>
- linuxPackages_xen_dom0.nvidia_x11 <https://gist.github.com/10bccb0fa3db7dac4cb5baf7f43e1721>
- linuxPackages_xen_dom0_hardened.nvidia_x11 <https://gist.github.com/ec0a51730037da688e29001ba32caa46>
- linuxPackages_zen.nvidia_x11 <https://gist.github.com/d5e80fa8d631c5439a8c377501e1c1a9>
- primus <https://gist.github.com/fbd8f3b9bcc040ed6f1656dd6ffd2bba>

  2 packages skipped due to time constraints:

- python38Packages.TheanoWithCuda
- python39Packages.TheanoWithCuda

  1 package built successfully:

- psensor

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
