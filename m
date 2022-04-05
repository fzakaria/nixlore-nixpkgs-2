From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-autopilot: 0.3.0 -> 0.3.1
Date: Tue, 05 Apr 2022 06:40:12 +0000
Message-ID: <167138.c1088323286@nixpkgs.nixlore.dev>
In-Reply-To: <167138@nixpkgs.nixlore.dev>
References: <167138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167138#issuecomment-1088323286
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bryanasdev000 I'd just not worry about setting `commit` and use `src.rev` instead. Then the bot updates would be fine and an update script isn't needed.
