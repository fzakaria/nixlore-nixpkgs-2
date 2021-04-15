From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swagger-codegen3: init at 3.0.25
Date: Thu, 15 Apr 2021 07:47:44 +0000
Message-ID: <111930.c820201796@nixpkgs.nixlore.dev>
In-Reply-To: <111930@nixpkgs.nixlore.dev>
References: <111930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111930#issuecomment-820201796
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I've just found out that both versions 2.X.X and 3.X.X are currently supported and maintained for different schema versions. Therefore, I've moved this definition to a new package so that both `swagger-codegen` versions could be packaged and updated independently.
