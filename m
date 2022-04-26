From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kalendar: Icon theme "breeze" not found.
Date: Tue, 26 Apr 2022 13:08:04 +0000
Message-ID: <170352.c1109775754@nixpkgs.nixlore.dev>
In-Reply-To: <170352@nixpkgs.nixlore.dev>
References: <170352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170352#issuecomment-1109775754
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for whatever reason this doesn't actually work
```
nix-shell -I 'https://github.com/NixOS/nixpkgs/archive/refs/heads/master.tar.gz' -p kalendar 
```
Though installing it through my flake like I did before did so I installed `kalendar` `libsForQt5.breeze-icons` from unstable.

That definitely gets me further but I still can't launch for a DB issue now.
```shell
kalendar
QML debugging is enabled. Only use this in a safe environment.
Connecting to deprecated signal QDBusConnectionInterface::serviceOwnerChanged(QString,QString,QString)
org.kde.pim.akonadiserver: Starting up the Akonadi Server...
akonadi.collectionattributetable
Error    : Table 'akonadi.collectionattributetable' doesn't exist in engine
status   : Operation failed
akonadi.collectionmimetyperelation
Error    : Table 'akonadi.collectionmimetyperelation' doesn't exist in engine
status   : Operation failed
akonadi.collectionpimitemrelation
Error    : Table 'akonadi.collectionpimitemrelation' doesn't exist in engine
status   : Operation failed
akonadi.collectiontable
Error    : Table 'akonadi.collectiontable' doesn't exist in engine
status   : Operation failed
akonadi.flagtable
Error    : Table 'akonadi.flagtable' doesn't exist in engine
status   : Operation failed
akonadi.mimetypetable
Error    : Table 'akonadi.mimetypetable' doesn't exist in engine
status   : Operation failed
akonadi.parttable
Error    : Table 'akonadi.parttable' doesn't exist in engine
status   : Operation failed
akonadi.parttypetable
Error    : Table 'akonadi.parttypetable' doesn't exist in engine
status   : Operation failed
akonadi.pimitemflagrelation
Error    : Table 'akonadi.pimitemflagrelation' doesn't exist in engine
status   : Operation failed
akonadi.pimitemtable
Error    : Table 'akonadi.pimitemtable' doesn't exist in engine
status   : Operation failed
akonadi.pimitemtagrelation
Error    : Table 'akonadi.pimitemtagrelation' doesn't exist in engine
status   : Operation failed
akonadi.relationtable
Error    : Table 'akonadi.relationtable' doesn't exist in engine
status   : Operation failed
akonadi.relationtypetable
Error    : Table 'akonadi.relationtypetable' doesn't exist in engine
status   : Operation failed
akonadi.resourcetable
Error    : Table 'akonadi.resourcetable' doesn't exist in engine
status   : Operation failed
akonadi.schemaversiontable
Error    : Table 'akonadi.schemaversiontable' doesn't exist in engine
status   : Operation failed
akonadi.tagattributetable
Error    : Table 'akonadi.tagattributetable' doesn't exist in engine
status   : Operation failed
akonadi.tagremoteidresourcerelationtable
Error    : Table 'akonadi.tagremoteidresourcerelationtable' doesn't exist in engine
status   : Operation failed
akonadi.tagtable
Error    : Table 'akonadi.tagtable' doesn't exist in engine
status   : Operation failed
akonadi.tagtypetable
Error    : Table 'akonadi.tagtypetable' doesn't exist in engine
status   : Operation failed

Repairing tables
akonadi.collectionattributetable
Error    : Table 'akonadi.collectionattributetable' doesn't exist in engine
status   : Operation failed
akonadi.collectionmimetyperelation
Error    : Table 'akonadi.collectionmimetyperelation' doesn't exist in engine
status   : Operation failed
akonadi.collectionpimitemrelation
Error    : Table 'akonadi.collectionpimitemrelation' doesn't exist in engine
status   : Operation failed
akonadi.collectiontable
Error    : Table 'akonadi.collectiontable' doesn't exist in engine
status   : Operation failed
akonadi.flagtable
Error    : Table 'akonadi.flagtable' doesn't exist in engine
status   : Operation failed
akonadi.mimetypetable
Error    : Table 'akonadi.mimetypetable' doesn't exist in engine
status   : Operation failed
akonadi.parttable
Error    : Table 'akonadi.parttable' doesn't exist in engine
status   : Operation failed
akonadi.parttypetable
Error    : Table 'akonadi.parttypetable' doesn't exist in engine
status   : Operation failed
akonadi.pimitemflagrelation
Error    : Table 'akonadi.pimitemflagrelation' doesn't exist in engine
status   : Operation failed
akonadi.pimitemtable
Error    : Table 'akonadi.pimitemtable' doesn't exist in engine
status   : Operation failed
akonadi.pimitemtagrelation
Error    : Table 'akonadi.pimitemtagrelation' doesn't exist in engine
status   : Operation failed
akonadi.relationtable
Error    : Table 'akonadi.relationtable' doesn't exist in engine
status   : Operation failed
akonadi.relationtypetable
Error    : Table 'akonadi.relationtypetable' doesn't exist in engine
status   : Operation failed
akonadi.resourcetable
Error    : Table 'akonadi.resourcetable' doesn't exist in engine
status   : Operation failed
akonadi.schemaversiontable
Error    : Table 'akonadi.schemaversiontable' doesn't exist in engine
status   : Operation failed
akonadi.tagattributetable
Error    : Table 'akonadi.tagattributetable' doesn't exist in engine
status   : Operation failed
akonadi.tagremoteidresourcerelationtable
Error    : Table 'akonadi.tagremoteidresourcerelationtable' doesn't exist in engine
status   : Operation failed
akonadi.tagtable
Error    : Table 'akonadi.tagtable' doesn't exist in engine
status   : Operation failed
akonadi.tagtypetable
Error    : Table 'akonadi.tagtypetable' doesn't exist in engine
status   : Operation failed
org.kde.pim.akonadiserver: Running DB initializer
org.kde.pim.akonadiserver: "\nSql error: Table 'akonadi.schemaversiontable' doesn't exist in engine QMYSQL: Unable to execute query\nQuery: ALTER TABLE SchemaVersionTable ADD COLUMN version INTEGER NOT NULL DEFAULT 0"
org.kde.pim.akonadiserver: Unable to initialize database.
org.kde.pim.akonadiserver: Shutting down AkonadiServer...
org.kde.pim.akonadicontrol: Application '/nix/store/p7wg7411qy61y914xw3qj0rhg73g236g-akonadi-21.12.3/bin/akonadiserver' exited normally...
org.kde.pim.akonadicore: Could not start/stop Akonadi!
Connecting to deprecated signal QDBusConnectionInterface::serviceOwnerChanged(QString,QString,QString)
org.kde.pim.akonadiserver: Starting up the Akonadi Server...
akonadi.collectionattributetable
Error    : Table 'akonadi.collectionattributetable' doesn't exist in engine
status   : Operation failed
akonadi.collectionmimetyperelation
Error    : Table 'akonadi.collectionmimetyperelation' doesn't exist in engine
status   : Operation failed
akonadi.collectionpimitemrelation
Error    : Table 'akonadi.collectionpimitemrelation' doesn't exist in engine
status   : Operation failed
akonadi.collectiontable
Error    : Table 'akonadi.collectiontable' doesn't exist in engine
status   : Operation failed
akonadi.flagtable
Error    : Table 'akonadi.flagtable' doesn't exist in engine
status   : Operation failed
akonadi.mimetypetable
Error    : Table 'akonadi.mimetypetable' doesn't exist in engine
status   : Operation failed
akonadi.parttable
Error    : Table 'akonadi.parttable' doesn't exist in engine
status   : Operation failed
akonadi.parttypetable
Error    : Table 'akonadi.parttypetable' doesn't exist in engine
status   : Operation failed
akonadi.pimitemflagrelation
Error    : Table 'akonadi.pimitemflagrelation' doesn't exist in engine
status   : Operation failed
akonadi.pimitemtable
Error    : Table 'akonadi.pimitemtable' doesn't exist in engine
status   : Operation failed
akonadi.pimitemtagrelation
Error    : Table 'akonadi.pimitemtagrelation' doesn't exist in engine
status   : Operation failed
akonadi.relationtable
Error    : Table 'akonadi.relationtable' doesn't exist in engine
status   : Operation failed
akonadi.relationtypetable
Error    : Table 'akonadi.relationtypetable' doesn't exist in engine
status   : Operation failed
akonadi.resourcetable
Error    : Table 'akonadi.resourcetable' doesn't exist in engine
status   : Operation failed
akonadi.schemaversiontable
Error    : Table 'akonadi.schemaversiontable' doesn't exist in engine
status   : Operation failed
akonadi.tagattributetable
Error    : Table 'akonadi.tagattributetable' doesn't exist in engine
status   : Operation failed
akonadi.tagremoteidresourcerelationtable
Error    : Table 'akonadi.tagremoteidresourcerelationtable' doesn't exist in engine
status   : Operation failed
akonadi.tagtable
Error    : Table 'akonadi.tagtable' doesn't exist in engine
status   : Operation failed
akonadi.tagtypetable
Error    : Table 'akonadi.tagtypetable' doesn't exist in engine
status   : Operation failed

Repairing tables
akonadi.collectionattributetable
Error    : Table 'akonadi.collectionattributetable' doesn't exist in engine
status   : Operation failed
akonadi.collectionmimetyperelation
Error    : Table 'akonadi.collectionmimetyperelation' doesn't exist in engine
status   : Operation failed
akonadi.collectionpimitemrelation
Error    : Table 'akonadi.collectionpimitemrelation' doesn't exist in engine
status   : Operation failed
akonadi.collectiontable
Error    : Table 'akonadi.collectiontable' doesn't exist in engine
status   : Operation failed
akonadi.flagtable
Error    : Table 'akonadi.flagtable' doesn't exist in engine
status   : Operation failed
akonadi.mimetypetable
Error    : Table 'akonadi.mimetypetable' doesn't exist in engine
status   : Operation failed
akonadi.parttable
Error    : Table 'akonadi.parttable' doesn't exist in engine
status   : Operation failed
akonadi.parttypetable
Error    : Table 'akonadi.parttypetable' doesn't exist in engine
status   : Operation failed
akonadi.pimitemflagrelation
Error    : Table 'akonadi.pimitemflagrelation' doesn't exist in engine
status   : Operation failed
akonadi.pimitemtable
Error    : Table 'akonadi.pimitemtable' doesn't exist in engine
status   : Operation failed
akonadi.pimitemtagrelation
Error    : Table 'akonadi.pimitemtagrelation' doesn't exist in engine
status   : Operation failed
akonadi.relationtable
Error    : Table 'akonadi.relationtable' doesn't exist in engine
status   : Operation failed
akonadi.relationtypetable
Error    : Table 'akonadi.relationtypetable' doesn't exist in engine
status   : Operation failed
akonadi.resourcetable
Error    : Table 'akonadi.resourcetable' doesn't exist in engine
status   : Operation failed
akonadi.schemaversiontable
Error    : Table 'akonadi.schemaversiontable' doesn't exist in engine
status   : Operation failed
akonadi.tagattributetable
Error    : Table 'akonadi.tagattributetable' doesn't exist in engine
status   : Operation failed
akonadi.tagremoteidresourcerelationtable
Error    : Table 'akonadi.tagremoteidresourcerelationtable' doesn't exist in engine
status   : Operation failed
akonadi.tagtable
Error    : Table 'akonadi.tagtable' doesn't exist in engine
status   : Operation failed
akonadi.tagtypetable
Error    : Table 'akonadi.tagtypetable' doesn't exist in engine
status   : Operation failed
org.kde.pim.akonadiserver: Running DB initializer
org.kde.pim.akonadiserver: "\nSql error: Table 'akonadi.schemaversiontable' doesn't exist in engine QMYSQL: Unable to execute query\nQuery: ALTER TABLE SchemaVersionTable ADD COLUMN version INTEGER NOT NULL DEFAULT 0"
org.kde.pim.akonadiserver: Unable to initialize database.
fish: Job 1, 'kalendar' terminated by signal SIGSEGV (Address boundary error)
```
I'm running sway a very minimal setup. I did wipe `~/.cache/KDE`
