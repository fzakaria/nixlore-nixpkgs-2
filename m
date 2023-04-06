From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alterx: init at 0.0.1
Date: Thu, 06 Apr 2023 19:57:10 +0000
Message-ID: <224645.c1499544942@nixpkgs.nixlore.dev>
In-Reply-To: <224645@nixpkgs.nixlore.dev>
References: <224645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224645#issuecomment-1499544942
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also @IndeedNotJames , does nixpkgs have some sort of automation to check/pull latest versions of packages . if so does it support a custom endpoint for pulling latest version of a tool

https://github.com/ryantm/nixpkgs-update (running under the bot account @r-ryantm) updates a lot.
See e.g. https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+projectdiscovery

 nixpkgs-update already supports 3 different update sources (repology, pypi and GitHub releases).
 Considering that @projectdiscovery seems to use GitHub releases, I don't think there's really a need to extend it with a custom endpoint :)
 
E.g. https://github.com/NixOS/nixpkgs/pull/224884 (logs for that run are at https://r.ryantm.com/log/interactsh/2023-04-05.log, in case you are interested) was done via the information provided at https://github.com/projectdiscovery/interactsh/releases

(Unless I misunderstood your question :sweat_smile:)
