From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marwaita: 9.1 -> 9.2
Date: Fri, 14 May 2021 16:18:30 +0000
Message-ID: <122739.c841346402@nixpkgs.nixlore.dev>
In-Reply-To: <122739@nixpkgs.nixlore.dev>
References: <122739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122739#issuecomment-841346402
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like that upstream has tagged 9.2 using the wrong commit (the same for tag 9.1) and that what is currently in master is what is intended as the 9.2 release. See:

![image](https://user-images.githubusercontent.com/1217934/118298715-361f4a80-b4b6-11eb-91d9-d69be3db92c1.png)

![image](https://user-images.githubusercontent.com/1217934/118298823-5c44ea80-b4b6-11eb-98ae-1dde5107b46a.png)

Therefore I am going to change this PR to update to head master and add a comment in the [issue upstream](https://github.com/darkomarko42/Marwaita/issues/11).
