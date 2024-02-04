From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: remove xdg-utils build dependency as it is wrapped later anyway
Date: Sun, 04 Feb 2024 23:44:07 +0000
Message-ID: <246038.r1861634353@nixpkgs.nixlore.dev>
In-Reply-To: <246038@nixpkgs.nixlore.dev>
References: <246038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246038#pullrequestreview-1861634353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

According to https://github.com/chromium/chromium/blob/121.0.6167.139/chrome/browser/shell_integration_linux.cc#L258 I think we don't need this here either.

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>
