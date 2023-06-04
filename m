From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.protoc-gen-swagger: init at b572618d0aadcef63224bf85ebba05270b573a53
Date: Sun, 04 Jun 2023 15:53:51 +0000
Message-ID: <235928.c1575618782@nixpkgs.nixlore.dev>
In-Reply-To: <235928@nixpkgs.nixlore.dev>
References: <235928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235928#issuecomment-1575618782
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The target version of grpc-gateway looks quite different. Is it still a valid package?

@natsukium I needed this to package https://github.com/flyteorg/flytekit/. I now see that [protoc-gen-swagger has been renamed protoc-gen-openapiv2](https://github.com/grpc-ecosystem/grpc-gateway/blob/7da715e510ff64375596028d4e5108d6255ceb01/docs/docs/development/grpc-gateway_v2_migration_guide.md#protoc-gen-swagger-has-been-renamed-protoc-gen-openapiv2). Let me check if this is actually being used in the upstream repository.
