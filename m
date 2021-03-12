From: "andreisergiu98" <andreisergiu98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jackett: 0.17.668 -> 0.17.677
Date: Fri, 12 Mar 2021 10:09:20 +0000
Message-ID: <115945.c797384211@nixpkgs.nixlore.dev>
In-Reply-To: <115945@nixpkgs.nixlore.dev>
References: <115945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115945#issuecomment-797384211
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I realize that moving to dotnet core means dropping i686 and I don't know if that's desired if it can be avoided. I think we could make a separate package `jackett-mono` or just use mono and drop this PR.
