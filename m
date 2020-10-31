From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager fail since 20.09
Date: Sat, 31 Oct 2020 19:25:53 +0000
Message-ID: <102256.c719976904@nixpkgs.nixlore.dev>
In-Reply-To: <102256@nixpkgs.nixlore.dev>
References: <102256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102256#issuecomment-719976904
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

duplicate of  #101904 
The issue is kwallet is not open and your secrets were stored there. If you simply reinput your credentials but save them "for all users" instead of "just this user" it shouldn't put that into the unopened kwallet. That should be workaround of just not using that particular function of networkmanager until it is fixed
