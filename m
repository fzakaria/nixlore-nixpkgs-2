From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earthly: init at 0.5.11
Date: Sun, 09 May 2021 23:12:46 +0000
Message-ID: <121524.r655122549@nixpkgs.nixlore.dev>
In-Reply-To: <121524@nixpkgs.nixlore.dev>
References: <121524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121524#pullrequestreview-655122549
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, I did some quick tests, it looks like I have a new tool in my toolbox.
The only thing I think would help is a post-installation phase to rename `debugger` and` shellrepeater` to something like `earthly- *` to not collide with other random binaries.

Reviewed-by: bryanasdev000 <bryanasdev000@users.noreply.github.com>
