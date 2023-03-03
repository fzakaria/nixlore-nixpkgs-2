From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PAM service fixups for plasma5 and sddm
Date: Fri, 03 Mar 2023 13:21:50 +0000
Message-ID: <217578.c1453526318@nixpkgs.nixlore.dev>
In-Reply-To: <217578@nixpkgs.nixlore.dev>
References: <217578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217578#issuecomment-1453526318
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is hard to answer without knowing your use case and setup. The straightforward answer is `security.pam.services.login.fprintAuth = false`. But I don't know if something else is including the `login` PAM service that use use with fprintd. In that case, maybe just enable it for that PAM service only?
