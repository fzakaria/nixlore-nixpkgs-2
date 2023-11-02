From: "lennyterra" <lennyterra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Thu, 02 Nov 2023 15:11:21 +0000
Message-ID: <225743.c1790926223@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1790926223
X-GitHub-Login: lennyterra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reporting Failure
- DeviceL LENOVO Thinkpad X1 Carbon Gen 9 20XWS1470
-  uname -a
    -  `Linux carb 6.1.60 #1-NixOS SMP PREEMPT_DYNAMIC Wed Oct 25 10:03:17 UTC 2023 x86_64 GNU/Linux`
- >nixos-version
23.05.20231101.34bdaaf (Stoat)
- lsmod | grep -Ei "int3472|ipu"
  - empty
- dmesg | grep -Ei "int3472|ipu"
  - empty
- acpi stuff:
  - empty
