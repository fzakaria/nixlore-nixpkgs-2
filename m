From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Fri, 12 Jan 2024 10:46:59 +0000
Message-ID: <224881.c1888862801@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#issuecomment-1888862801
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Docs should build now since the dnsmasq PR was merged.

I attempted a NixOS test, but the service startup currently performs network requests regardless of configuration. Naturally those fail due to the test sandboxing.

I'll look at patching that behaviour out and implementing a test after this PR.
