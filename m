From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: init at 1.15.0
Date: Sun, 26 Mar 2023 09:18:19 +0000
Message-ID: <220440.c1484040684@nixpkgs.nixlore.dev>
In-Reply-To: <220440@nixpkgs.nixlore.dev>
References: <220440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220440#issuecomment-1484040684
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed https://github.com/NixOS/nixpkgs/pull/218143/commits/92ed5a309d0a8a35e61943bb9c61681c96048d53 in #218143 for this package to use webkitgtk6.0 (because support for 5.0 [is gone in](https://github.com/WebKit/WebKit/blob/webkitgtk-2.40.0/Source/cmake/OptionsGTK.cmake#L224-L236) latest webkitgtk builds), can you test whether this still works on gnome branch? (e.g. I saw https://gitlab.com/valos/Komikku/-/merge_requests/195)
