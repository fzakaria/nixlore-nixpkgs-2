From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix document for freeformType
Date: Mon, 10 Aug 2026 11:56:12 +0000
Message-ID: <230208.c5239775961@nixpkgs.nixlore.dev>
In-Reply-To: <230208@nixpkgs.nixlore.dev>
References: <230208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230208#issuecomment-5239775961
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change appears to be incorrect. "freeformType" is intentionally a special top-level module attribute; "unifyModuleSyntax" converts it to "config._module.freeformType". Using "_module.freeformType" alongside "options" makes "_module" an unsupported top-level attribute.
