From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-todo: Apply patch to fix build race condition
Date: Tue, 09 Nov 2021 10:06:07 +0000
Message-ID: <145177.c963997652@nixpkgs.nixlore.dev>
In-Reply-To: <145177@nixpkgs.nixlore.dev>
References: <145177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145177#issuecomment-963997652
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not see a benefit of vendoring it. If anything, we could just fetch the commit from https://gitlab.gnome.org/GNOME/gnome-todo/-/merge_requests/110.

And again, the patch is insufficient to fix the issue, it only reduces the probability.
