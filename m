From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix sandboxed builds on darwin
Date: Mon, 06 Mar 2023 19:36:32 +0000
Message-ID: <217587.r1327069242@nixpkgs.nixlore.dev>
In-Reply-To: <217587@nixpkgs.nixlore.dev>
References: <217587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217587#pullrequestreview-1327069242
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a big fan of forcing globalization off for every app, since it has actual changes to runtime functionality. It would be better if a workaround that doesn't involves disabling globalization would be found :) Otherwise, at least at a noticable warning note about it in `dotnet.section.md`
