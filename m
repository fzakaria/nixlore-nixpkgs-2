From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.gitlab-runner: support runner description
Date: Thu, 28 Jul 2022 15:17:41 +0000
Message-ID: <170396.c1198298157@nixpkgs.nixlore.dev>
In-Reply-To: <170396@nixpkgs.nixlore.dev>
References: <170396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170396#issuecomment-1198298157
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke the unregistering, e.g., the runners are never removed when you use description instead of name. currently investigating.
