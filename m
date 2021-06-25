From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to enable OpenCL with AMD Radeon VII
Date: Fri, 25 Jun 2021 09:01:58 +0000
Message-ID: <128078.c868345655@nixpkgs.nixlore.dev>
In-Reply-To: <128078@nixpkgs.nixlore.dev>
References: <128078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128078#issuecomment-868345655
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is mentioned in the release notes:

https://rocmdocs.amd.com/en/latest/Current_Release_Notes/Current-Release-Notes.html#driver-compability-issue-in-rocm-v4-1

Unfortunately, it is not clear what the minimum required driver/kernel version is. I do not have the necessary hardware anymore (and they dropped RX5x0 support), so I can't test this either :(.
