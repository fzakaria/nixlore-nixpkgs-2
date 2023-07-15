From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dendrite 0.13.1 - level=panic msg="failed to connect to room server db" error="unable to insert executed migrations: unable to prepare insert statement: database is locked"
Date: Sat, 15 Jul 2023 13:36:16 +0000
Message-ID: <243621.c1636771654@nixpkgs.nixlore.dev>
In-Reply-To: <243621@nixpkgs.nixlore.dev>
References: <243621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243621#issuecomment-1636771654
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works :partying_face: thanks a lot for the quick fix !! :hugs:

```@console
systemd[1]: Starting Dendrite Matrix homeserver...
systemd[1]: Started Dendrite Matrix homeserver.
dendrite[3876561]: time="2023-07-15T13:32:27.417739333Z" level=info msg="Dendrite version 0.13.1"
dendrite[3876561]: time="2023-07-15T13:32:28.177982412Z" level=info msg="Starting nats-server" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.178176452Z" level=info msg="  Version:  2.9.19" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.178222003Z" level=info msg="  Git:      [not set]" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.178290293Z" level=info msg="  Name:     monolith" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.178334578Z" level=info msg="  Node:     XXXXXXXXX" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.178373548Z" level=info msg="  ID:       XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.178481413Z" level=warning msg="Maximum payloads over 8.00 MB are generally discouraged and could lead to poor performance" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.178659449Z" level=info msg="Starting JetStream" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.179785942Z" level=info msg="    _ ___ _____ ___ _____ ___ ___   _   __  __" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.179898778Z" level=info msg=" _ | | __|_   _/ __|_   _| _ \\ __| /_\\ |  \\/  |" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.179987333Z" level=info msg="| || | _|  | | \\__ \\ | | |   / _| / _ \\| |\\/| |" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.180069833Z" level=info msg=" \\__/|___| |_| |___/ |_| |_|_\\___/_/ \\_\\_|  |_|" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.180151228Z" level=info component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.180231444Z" level=info msg="         https://docs.nats.io/jetstream" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.180334524Z" level=info component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.180405479Z" level=info msg="---------------- JETSTREAM ----------------" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.180497954Z" level=info msg="  Max Memory:      94.28 GB" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.180582510Z" level=info msg="  Max Storage:     44.43 GB" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.180675160Z" level=info msg="  Store Directory: \"/tmp/nats/jetstream\"" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.180755715Z" level=info msg=------------------------------------------- component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.181674128Z" level=info msg="Server is ready" component=jetstream
dendrite[3876561]: time="2023-07-15T13:32:28.336907628Z" level=info msg="Enabling shared secret registration at /_synapse/admin/v1/register"
dendrite[3876561]: time="2023-07-15T13:32:28.400687387Z" level=info msg="Starting external listener on :8448"
dendrite[3876561]: time="2023-07-15T13:32:28.400907388Z" level=info msg="Starting external listener on :8008"
```
