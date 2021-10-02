From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix ssh kerberos by removing duplicate ::1 line in /etc/hosts
Date: Sat, 02 Oct 2021 16:09:28 +0000
Message-ID: <129270.c932776563@nixpkgs.nixlore.dev>
In-Reply-To: <129270@nixpkgs.nixlore.dev>
References: <129270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129270#issuecomment-932776563
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's unfortunate.
I will investigate why ssh+kerberos insists on getting the principal name this way.
Perhaps I should look for a solution there instead of in the /etc/hosts structure.
