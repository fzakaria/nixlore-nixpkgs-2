From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.tz is incompatible with new tzdata format
Date: Thu, 05 Nov 2020 16:47:19 +0000
Message-ID: <102937.c722498648@nixpkgs.nixlore.dev>
In-Reply-To: <102937@nixpkgs.nixlore.dev>
References: <102937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102937#issuecomment-722498648
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. `tz` isn't the only program that's incompatible with the new format. We've broken other packages assuming it was just impure test churn. See #102946
