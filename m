From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonImportsCheckPhase: run {pre,post}PythonImportsCheck
Date: Fri, 23 Apr 2021 06:42:33 +0000
Message-ID: <120300.c825429021@nixpkgs.nixlore.dev>
In-Reply-To: <120300@nixpkgs.nixlore.dev>
References: <120300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120300#issuecomment-825429021
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason why `pythonImportsCheckPhase` runs before `preCheck`? I'd think it should be the other way around, since it's "just another check".

IMHO, a better patch would be to fix that ordering issue, rather than possible running `preCheck` multiple times, or adding yet another pre* phase.
