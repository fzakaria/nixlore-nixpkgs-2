From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PAM service fixups for plasma5 and sddm
Date: Fri, 03 Mar 2023 12:14:17 +0000
Message-ID: <217578.c1453445418@nixpkgs.nixlore.dev>
In-Reply-To: <217578@nixpkgs.nixlore.dev>
References: <217578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217578#issuecomment-1453445418
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks sddm if fprintd is enabled - it doesn't support fingerprint sensors (it just asks for both password and fingerprint, and seems kwallet is broken too). I had it disabled via `security.pam.services.sddm.fprintAuth = false`. Any idea how it can be disabled now? :)
