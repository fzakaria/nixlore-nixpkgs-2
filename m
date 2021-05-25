From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TLP defaults to `powersave` scheduler, which results in terrible performance on recent kernels
Date: Tue, 25 May 2021 01:43:51 +0000
Message-ID: <119746.c847467856@nixpkgs.nixlore.dev>
In-Reply-To: <119746@nixpkgs.nixlore.dev>
References: <119746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119746#issuecomment-847467856
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't look around much to verify this, but according to the [Arch wiki](https://wiki.archlinux.org/title/CPU_frequency_scaling#Scaling_governors), CPUs using `acpi-cpufreq` driver should default to `schedutil` since 5.10. I don't think this is just an upstream issue, and it is going to cause a lot of pain when NixOS 21.05 releases.
