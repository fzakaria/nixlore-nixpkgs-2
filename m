From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insulator2: init at 2.12.2
Date: Fri, 29 Sep 2023 14:31:21 +0000
Message-ID: <256675.r1650906186@nixpkgs.nixlore.dev>
In-Reply-To: <256675@nixpkgs.nixlore.dev>
References: <256675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256675#pullrequestreview-1650906186
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This seems to fail for me.

`nix build -L ./#insulator2`

```
source> unpacking source archive /build/v2.12.2.tar.gz
offline> patching sources
offline> updateAutotoolsGnuConfigScriptsPhase
offline> configuring
offline> no configure script, doing nothing
offline> building
offline> downloading https://registry.yarnpkg.com/@ampproject/remapping/-/remapping-2.2.0.tgz
offline> downloading https://registry.yarnpkg.com/@babel/code-frame/-/code-frame-7.18.6.tgz
offline> downloading https://registry.yarnpkg.com/@babel/code-frame/-/code-frame-7.21.4.tgz
offline> downloading https://registry.yarnpkg.com/@babel/compat-data/-/compat-data-7.20.10.tgz
avro-b8b83b7> remote: Total 2589 (delta 781), reused 1230 (delta 349), pack-reused 0
avro-b8b83b7> Receiving objects: 100% (2589/2589), 3.06 MiB | 2.18 MiB/s, done.
avro-b8b83b7> Resolving deltas: 100% (781/781), done.
avro-b8b83b7> From https://github.com/apache/avro
avro-b8b83b7>  * branch            b8b83b72f7184cf1b388fc20331d11eabbd93e06 -> FETCH_HEAD
avro-b8b83b7> Switched to a new branch 'fetchgit'
avro-b8b83b7> Submodule 'doc/themes/docsy' (https://github.com/google/docsy) registered for path 'doc/themes/docsy'
avro-b8b83b7> Cloning into '/nix/store/nsfi1gzyyl4jazhgfab8y4f5h8b5m9yp-avro-b8b83b7/doc/themes/docsy'...
offline> node:events:492
offline>       throw er; // Unhandled 'error' event
offline>       ^
offline> Error: write EPROTO C007E9F7FF7F0000:error:0A000410:SSL routines:ssl3_read_bytes:sslv3 alert handshake failure:ssl/record/rec_layer_s3.c:1586:SSL alert number 40
offline>     at WriteWrap.onWriteComplete [as oncomplete] (node:internal/stream_base_commons:94:16)
offline> Emitted 'error' event on ClientRequest instance at:
offline>     at TLSSocket.socketErrorListener (node:_http_client:501:9)
offline>     at TLSSocket.emit (node:events:514:28)
offline>     at emitErrorNT (node:internal/streams/destroy:151:8)
offline>     at emitErrorCloseNT (node:internal/streams/destroy:116:3)
offline>     at process.processTicksAndRejections (node:internal/process/task_queues:82:21) {
offline>   errno: -71,
offline>   code: 'EPROTO',
offline>   syscall: 'write'
offline> }
offline> Node.js v18.17.1
```
