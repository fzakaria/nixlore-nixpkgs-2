From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 20.0.5 -> 21.1.1
Date: Fri, 07 Apr 2023 17:57:55 +0000
Message-ID: <219010.c1500508348@nixpkgs.nixlore.dev>
In-Reply-To: <219010@nixpkgs.nixlore.dev>
References: <219010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219010#issuecomment-1500508348
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

21.0.2 is still broken for me-  looks like the fix from https://github.com/keycloak/keycloak/issues/17264 has not yet made it in.

```
Apr 07 19:52:03 nucnix1 keycloak-start[36549]: Caused by: java.lang.IllegalArgumentException: failed initializing component ThreadPool in protocol UDP: java.lang.IllegalStateException: failed to create virtual thread pool: java.lang.UnsupportedOperationException: Preview Features not enabled, need to run with --enable-preview
Apr 07 19:52:03 nucnix1 keycloak-start[36549]:         at org.jgroups.stack.ProtocolStack.lambda$initComponents$7(ProtocolStack.java:861)
Apr 07 19:52:03 nucnix1 keycloak-start[36549]:         at org.jgroups.util.Util.forAllComponents(Util.java:3368)
