From: "IanLuo" <IanLuo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Sun, 23 Jul 2023 15:46:32 +0000
Message-ID: <243448.c1646873577@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-1646873577
X-GitHub-Login: IanLuo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this issue too, seems the files should be placed in a 'cache' folder inside flutter store object, there's no way to create it incrementally, and the 'cache' folder can not be changed.
