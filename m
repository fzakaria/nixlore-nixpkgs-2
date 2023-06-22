From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-lint: remove top-level attribute
Date: Thu, 22 Jun 2023 21:07:08 +0000
Message-ID: <236766.c1603316831@nixpkgs.nixlore.dev>
In-Reply-To: <236766@nixpkgs.nixlore.dev>
References: <236766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236766#issuecomment-1603316831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes this might be fine, but the toplevel attributes are part of Nixpkgs API, so we shouldn't break this without deprecating it

We don't do this in similar cases where the breakage might be even more likely.

Also Nixpkgs "API" is nowhere defined or stability guaranteed especially for other things like inputs where we keep almost no compability.
