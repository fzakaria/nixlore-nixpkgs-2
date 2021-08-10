From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glab: 1.18.1 -> 1.19.0
Date: Tue, 10 Aug 2021 22:04:26 +0000
Message-ID: <133394.c896343177@nixpkgs.nixlore.dev>
In-Reply-To: <133394@nixpkgs.nixlore.dev>
References: <133394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133394#issuecomment-896343177
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann I'd like to kindly ask that you don't remove the `ofborg-internal-error` label. I investigate every single one (though maybe not as quickly as I would like), and if the label has been removed, it makes it that much more difficult to look into. I remove them myself, after I've looked at the logs to see if it's GitHub being GitHub and sending incomplete API responses, or if there's some case we haven't handled.

That being said, GitHub Actions seems to be having trouble (https://www.githubstatus.com/incidents/lc8s9rtyjmgq), so there's a chance this won't work until they've resolved things on their side.

@ofborg eval
