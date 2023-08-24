From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs manual: Python chapter structural problems
Date: Thu, 24 Aug 2023 14:23:13 +0000
Message-ID: <246234.c1691783828@nixpkgs.nixlore.dev>
In-Reply-To: <246234@nixpkgs.nixlore.dev>
References: <246234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246234#issuecomment-1691783828
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the hooks documentation, we discussed with the @NixOS/documentation-team a while ago whether it would make sense to extract the documentation comments and strip them from the build to avoid mass rebuilds when editing them. It needs some research whether it's meaningful, and @roberth suggested that in the meantime we could just add `.md` files next to the hooks.
