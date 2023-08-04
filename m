From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib.getExe: Do not make assumptions about the main program"
Date: Fri, 04 Aug 2023 14:30:13 +0000
Message-ID: <247120.r1562999184@nixpkgs.nixlore.dev>
In-Reply-To: <247120@nixpkgs.nixlore.dev>
References: <247120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247120#pullrequestreview-1562999184
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Strange error messages tend to be caused by assumptions in generic code. This is one of them. Removing the assumption improved the predictability of the code and the quality of error messages at the temporary cost of some inconvenience.

I sure hope we can look past the inconvenience in order to make a substantial and permanent improvement in robustness.
