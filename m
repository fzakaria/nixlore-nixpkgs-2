From: "JoshStrobl" <JoshStrobl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Fri, 31 Mar 2023 12:50:34 +0000
Message-ID: <216737.c1491878925@nixpkgs.nixlore.dev>
In-Reply-To: <216737@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#issuecomment-1491878925
X-GitHub-Login: JoshStrobl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Search Locations was removed in Budgie Control Center in https://github.com/BuddiesOfBudgie/budgie-control-center/commit/434c551b6963abf2a4e26a1865338824e4c7eb15 as Budgie Desktop does not have that sort of functionality. tracker is not required for any Budgie components.

In the case of libsoup, as you noted it is not required for Budgie Control Center but rather required for gnome-online-accounts. It may have been pulled in for goa-1.0 / goa-backend-1.0 but it should be a dep of those not BCC. BCC does not link against it.
