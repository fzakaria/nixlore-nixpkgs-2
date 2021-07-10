From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME needs to check revocation for unexpired certificates.
Date: Sat, 10 Jul 2021 12:13:37 +0000
Message-ID: <129838.c877628414@nixpkgs.nixlore.dev>
In-Reply-To: <129838@nixpkgs.nixlore.dev>
References: <129838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129838#issuecomment-877628414
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds reasonable enough to me. It seems that it ideally would be some sort of failure still, but I guess you would get an email from the CA anyways so silently failing isn't a major issue. I agree that it shouldn't block deploys so this is probably the best we can do at the moment.

For now I think that checking an OSCP response if available every 24h is fine. We can revisit and use the CA-recommended values if the ACME Renewal Information (ARI) API goes anywhere.
