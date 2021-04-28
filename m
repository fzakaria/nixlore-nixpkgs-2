From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: editorconfig enforcement for PR is counterproductive
Date: Wed, 28 Apr 2021 17:23:15 +0000
Message-ID: <121027.c828636145@nixpkgs.nixlore.dev>
In-Reply-To: <121027@nixpkgs.nixlore.dev>
References: <121027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121027#issuecomment-828636145
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, @alyssais. I think the editorconfig is really useful for getting everybody's editors essentially configured the same in a lot of fundamental ways. I find this improves collaboration and reduces nitpicks or weirdness like editing a 4-space indented file from someone who didn't know and having your editor start adding 2 space indentations. Editorconfig is a fairly widely adopted standard, GitHub's web editor respects it, and essentially every text editor of significant use has built-in support or plugin.

In summary I'm a big fan of educating users on how to configure their editor for editorconfig. It'll improve their experience when contributing to a wide variety of other OSS projects too.
