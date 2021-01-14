From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 86.0.4240.183 -> 86.0.4240.193
Date: Thu, 14 Jan 2021 11:21:14 +0000
Message-ID: <103294.c760133813@nixpkgs.nixlore.dev>
In-Reply-To: <103294@nixpkgs.nixlore.dev>
References: <103294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103294#issuecomment-760133813
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen thanks! Guess this means I should remove the "9.needs: port to stable" in the future, right? (I thought it wouldn't matter if the PR's closed but in hindsight it seems like a good idea to remove the label so that it is clear that the update got backported.)
Or tbh I'll probably just stop using the label for future Chromium updates (or assign "8.has: port to stable" right away so that I don't have to remember to update it) as security updates need to be backported anyway. Would be nice if we had a bot for backports... :)
