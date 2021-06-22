From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: hardcode jdk paths and use latest jdk by default
Date: Tue, 22 Jun 2021 19:07:42 +0000
Message-ID: <127456.c866256707@nixpkgs.nixlore.dev>
In-Reply-To: <127456@nixpkgs.nixlore.dev>
References: <127456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127456#issuecomment-866256707
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@starcraft66 `multimc` picks the java from PATH and sets it as default before checking given paths. I just moved the caller function and It looks like it works as expected.
![Ekran görüntüsü_2021-06-22_21-59-49](https://user-images.githubusercontent.com/33374965/122984909-3a3c6300-d3a6-11eb-8ef2-3b98edd8476f.png)
