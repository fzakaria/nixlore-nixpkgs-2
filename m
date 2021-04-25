From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonImportsCheckPhase: run {pre,post}PythonImportsCheck
Date: Sun, 25 Apr 2021 13:58:08 +0000
Message-ID: <120300.c826329163@nixpkgs.nixlore.dev>
In-Reply-To: <120300@nixpkgs.nixlore.dev>
References: <120300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120300#issuecomment-826329163
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think package authors assumptions that the hooks will run in a simple linear order will trip us up here.
