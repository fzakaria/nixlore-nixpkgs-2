From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kwallet pam fix
Date: Sat, 05 Dec 2020 04:00:36 +0000
Message-ID: <103080.c739119170@nixpkgs.nixlore.dev>
In-Reply-To: <103080@nixpkgs.nixlore.dev>
References: <103080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103080#issuecomment-739119170
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to SDDM upstream, we should not even be using their PAM configuration, it is provided only as an example. Also, it seems like the PAM update is not necessary for the fix?
