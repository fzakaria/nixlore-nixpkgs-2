From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.8.5 -> 0.9.0
Date: Mon, 30 Jan 2023 01:45:00 +0000
Message-ID: <213450.c1407864456@nixpkgs.nixlore.dev>
In-Reply-To: <213450@nixpkgs.nixlore.dev>
References: <213450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213450#issuecomment-1407864456
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wegank The resholve break on your system is presumably due to the knownVunerabilities attr (though I'll admit I'm not sure when this does/doesn't get reported; it seems semi-stateful. IIRC it happened when I reviewed my first PR after `knownVulnerabilities` was added, but I don't think I've seen it since.
> 
> You may be able to check the log to confirm? (Since everything else built, I assume this is the reason.)

Yes, exactly.
