From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.11] azure-sdk-for-cpp.core: 1.16.3 -> 1.16.5
Date: Sun, 13 Dec 2026 23:02:41 +0000
Message-ID: <601532.r6322776137@nixpkgs.nixlore.dev>
In-Reply-To: <601532@nixpkgs.nixlore.dev>
References: <601532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601532#pullrequestreview-6322776137
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

should be fine to backport. built `azure-sdk-for-cpp.core` on all three major platforms and `arrow-cpp` and `azure-sdk-for-cpp.{core,core-tracing-opentelemetry,storage-blobs,messaging-eventhubs,security-attestation,storage-queues,security-keyvault-certificates,messaging-eventhubs-checkpointstore-blob,identity,storage-common,data-tables,security-keyvault-secrets,core-amqp,storage-files-datalake,storage-files-shares,security-keyvault-administration,security-keyvault-keys}` on x86_64-linux on the release-26.11/staging-26.11 merge-base.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
