From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 24 Nov 2020 12:16:14 +0000
Message-ID: <100655.c732937719@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-732937719
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many users are having issues with 5.13, whether it be due to Pressure Vessel, Steam Runtime, etc. I would say this is more of a generic steam issue than an issue with just NixOS.

No, please do not mix up non-NixOS issues with this issue report.

The switch from the scout `LD_LIBRARY_PATH` runtime to the soldier container for Proton 5.13 changes a lot, and there are several regressions as a result - some of them on all OSs, some of them on specific OSs, and some that depend on the precise details of the system configuration. That does not mean that all those regressions are the same bug, or that they all have the same root cause!

Mixing up different regressions just makes it harder to keep track of what is fixed and what is still pending. The harder you make it, the more time we will have to spend triaging and checking the status of various issues, which is time that we cannot spend on actually fixing things.
