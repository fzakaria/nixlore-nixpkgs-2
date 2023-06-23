From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-lint: remove top-level attribute
Date: Fri, 23 Jun 2023 08:39:36 +0000
Message-ID: <236766.c1603936554@nixpkgs.nixlore.dev>
In-Reply-To: <236766@nixpkgs.nixlore.dev>
References: <236766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236766#issuecomment-1603936554
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah Nixpkgs's API is not defined anywhere, so we have to infer it from people's expectations. And while people generally don't expect to be able to rely on things like derivation attributes, the top-level attributes are undoubtedly something people expect to be able to rely on.
