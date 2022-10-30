From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Set CONFIG_NO_HZ_FULL=y.
Date: Sun, 30 Oct 2022 16:52:12 +0000
Message-ID: <198666.r1161164128@nixpkgs.nixlore.dev>
In-Reply-To: <198666@nixpkgs.nixlore.dev>
References: <198666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198666#pullrequestreview-1161164128
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds good since the docs say we're supposed to have it on!

Maybe the reasoning behind that is a little less relevant with how easy it is to add custom kernel config options on NixOS, but many people will not want to sit through that sort of long rebuild.

Shame it comes with a small perf impact.

Reviewed-by: LunNova <LunNova@users.noreply.github.com>
