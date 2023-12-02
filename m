From: "JRR3" <JRR3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flax: missing runtime dependency
Date: Sat, 02 Dec 2023 20:02:13 +0000
Message-ID: <209366.c1837241302@nixpkgs.nixlore.dev>
In-Reply-To: <209366@nixpkgs.nixlore.dev>
References: <209366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209366#issuecomment-1837241302
X-GitHub-Login: JRR3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, Sandro. However, I ran the home-manager switch command again today and I got the same error:

I am using python 3.10

error: builder for '/nix/store/qsxg6fsrzici8vrik6znn3fppwaphxxb-python3.10-flax-0.6.5.drv' failed with exit code 1;
       last 10 log lines:
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./flax-0.6.5-py3-none-any.whl
       > Requirement already satisfied: numpy>=1.12 in /nix/store/v7h09nqghq11903zdrxkqwmsvx5vfcw4-python3.10-numpy-1.24.2/lib/python3.10/site-packages (from flax==0.6.5) (1.24.2)
       > Requirement already satisfied: PyYAML>=5.4.1 in /nix/store/ni6vlicv2zmrqabrab12ibbb7mrs5nfr-python3.10-pyyaml-6.0/lib/python3.10/site-packages (from flax==0.6.5) (6.0)
       > Requirement already satisfied: typing-extensions>=4.1.1 in /nix/store/yd2chfzz0bcw0xb7da0g1iy6izfbks0r-python3.10-typing-extensions-4.5.0/lib/python3.10/site-packages (from flax==0.6.5) (4.5.0)
       > ERROR: Could not find a version that satisfies the requirement orbax (from flax) (from versions: none)
       > ERROR: No matching distribution found for orbax
       > 
       For full logs, run 'nix log /nix/store/qsxg6fsrzici8vrik6znn3fppwaphxxb-python3.10-flax-0.6.5.drv'.
error: 1 dependencies of derivation '/nix/store/0pjlbhbcbaf1yb7k01xw2yfnpyqg2axw-python3-3.10.11-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/slzcz8iy5nar430a67b6nzvq0bzrnr4x-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w0vjj5gj958yw67di1x8x43yabyncwhq-home-manager-generation.drv' failed to build
