From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Use asciidoctor instead of asciidoc for manpages
Date: Thu, 29 Oct 2020 15:21:37 +0000
Message-ID: <102020.c718825177@nixpkgs.nixlore.dev>
In-Reply-To: <102020@nixpkgs.nixlore.dev>
References: <102020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102020#issuecomment-718825177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building this PR on darwin it fails because pango fails to build. I created #102059 to fix this which should be merged before or along with this PR or we break a lot for darwin.
