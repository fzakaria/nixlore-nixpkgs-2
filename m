From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rover: init at 0.4.8
Date: Sun, 20 Mar 2022 23:48:38 +0000
Message-ID: <164986.c1073375897@nixpkgs.nixlore.dev>
In-Reply-To: <164986@nixpkgs.nixlore.dev>
References: <164986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164986#issuecomment-1073375897
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you include another platform in a PR, the ci runs and will tell you what error it gets.
it might not be an obvious error, but 90% of the time it's just a missing framework. It says something like missing framework Security. And then you just need to add security from darwin frameworks.
