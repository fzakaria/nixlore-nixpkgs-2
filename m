From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiki-tui: init at unstable-2021-10-20
Date: Wed, 20 Oct 2021 20:03:15 +0000
Message-ID: <142391.c947994280@nixpkgs.nixlore.dev>
In-Reply-To: <142391@nixpkgs.nixlore.dev>
References: <142391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142391#issuecomment-947994280
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not appear that the homepage URL exists. I believe the meta should look like this: 

```
{
  meta = with lib; {
    description = "A simple and easy to use Wikipedia Text User Interface";
    homepage = "https://github.com/Builditluc/wiki-tui";
    license = licenses.mit;
    maintainers = with maintainers; [ legendofmiracles ];
    mainProgram = "wiki-tui";
  };
}
```
