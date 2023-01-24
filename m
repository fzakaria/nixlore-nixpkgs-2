From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper: 20230117 -> 20230124
Date: Tue, 24 Jan 2023 20:55:29 +0000
Message-ID: <212483.c1402642649@nixpkgs.nixlore.dev>
In-Reply-To: <212483@nixpkgs.nixlore.dev>
References: <212483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212483#issuecomment-1402642649
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully transcribed todays Tagesschau episode.

```
❯ ./result/bin/whisper --model small /tmp/tagesschau\ 20_00\ Uhr,\ 24.01.2023\ \[0QC9O_9JV5E\].opus
/nix/store/rjfcsabss2cjqnxqm4wg36psvx969p96-python3.10-whisper-20230124/lib/python3.10/site-packages/whisper/transcribe.py:78: UserWarning: FP16 is not supported on CPU; using FP32 instead
  warnings.warn("FP16 is not supported on CPU; using FP32 instead")
Detecting language using up to the first 30 seconds. Use `--language` to specify the language
Detected language: German
[00:00.000 --> 00:08.000]  Hier ist das 1. Deutsche Fernsehen mit der Tagesschau.
[00:08.000 --> 00:18.000]  Heute im Studio, Konstantin Schreiber.
[00:18.000 --> 00:22.000]  Guten Abend, meine Damen und Herren. Ich begrüße Sie zur Tagesschau.
[00:22.000 --> 00:25.000]  Die Bundesregierung hat offenbar entschieden,
[00:25.000 --> 00:28.000]  Kampfpanzer des Types Leopard 2 an die Ukraine zu liefern.
[00:28.000 --> 00:32.000]  Das geht aus Informationen des ARD-Hauptstadtstudios hervor.
[00:32.000 --> 00:36.000]  Auch Verbündeten soll eine Freigabe für Leopard-Lieferungen erteilt werden.
[00:36.000 --> 00:42.000]  Medienberichten zufolge wollen auch die USA schwere Kampfpanzer zur Verfügung stellen.
[00:42.000 --> 00:46.000]  Die polnische Regierung hatte am Vormittag offiziell beantragt,
[00:46.000 --> 00:52.000]  Leopard 2 Panzer aus deutscher Produktion an die Ukraine liefern zu dürfen.
[00:52.000 --> 00:54.000]  Es kostet sie viel Kraft.
[00:54.000 --> 00:58.000]  Ukrainische Soldaten zwei Kilometer von der Front entfernt,
[00:58.000 --> 01:02.000]  versuchen, diese alten sowjetischen Panzer zu reparieren.
[01:02.000 --> 01:06.000]  Diesen Drei für den Schrott, sagt dieser Soldat.
[01:06.000 --> 01:08.000]  Nun scheint sich zu verdichten.
[01:08.000 --> 01:11.000]  Die Ukraine könnte neue, moderne Kampfpanzer bekommen,
[01:11.000 --> 01:13.000]  auch Leopard aus deutscher Produktion.
[01:13.000 --> 01:16.000]  Die Ukraine hat dazu letztens den Druck auf die Verbündeten erhöht.
[01:16.000 --> 01:22.000]  Wir kämpfen ums Überleben und weitere Gebiete können wir nicht befreien
[01:22.000 --> 01:28.000]  und weitere Mitbürger aus den besetzten Gebieten werden wir nicht befreien können,
[01:28.000 --> 01:33.000]  wenn wir unsere Soldaten ungeschützt in die Kampfzone schicken
[01:33.000 --> 01:37.000]  und wenn wir keine Schützenpanzer und Kampfpanzer haben.
[01:37.000 --> 01:41.000]  Klar ist, Polen will in Deutschland produzierte Leopard-Panzer abgeben
[01:41.000 --> 01:45.000]  und lässt am Vormittag wissen, wie ihr Twitter nun ein Antrag an Deutschland gestellt zu haben.
[01:45.000 --> 01:48.000]  Die Bundesregierung muss die Allieferung zustimmen.
[01:48.000 --> 01:51.000]  Ich hoffe, dass diese Antwort aus Deutschland diesmal schnell kommt,
[01:51.000 --> 01:53.000]  denn Deutschland verzögert weicht aus.
[01:53.000 --> 01:59.000]  Das Handeln ist schwer nachvollziehbar.
[01:59.000 --> 02:03.000]  Aus dem Bundeswirtschaftsministerium, das am ersten Schritt zuständig ist,
[02:03.000 --> 02:07.000]  heißt das am Nachmittag nur, der Antrag würde mit gebotener Dringlichkeit geprüft.
[02:07.000 --> 02:10.000]  Verteidigungsminister Pistorius will vorbereitet sein
[02:10.000 --> 02:13.000]  und sich mit den Verbündeten absprechen.
[02:13.000 --> 02:16.000]  Welche Einheiten, welche Verbände kann ich wo zusammenschließen,
[02:16.000 --> 02:21.000]  die dann auch was Nachschub und Unterhaltung und Instandssetzung
[02:21.000 --> 02:25.000]  dann auch vernünftig versorgt werden und zum Einsatz gebracht werden können.
[02:25.000 --> 02:27.000]  All darauf bereiten wir uns jetzt vor
[02:27.000 --> 02:32.000]  und für den Fall einer positiven Entscheidung werden wir dann sehr schnell handlungsfähig sein.
[02:32.000 --> 02:35.000]  Endlich eine Entscheidung zeitnah erwartet die Union.
[02:35.000 --> 02:39.000]  Wir gehen davon aus, dass der Bundesverteidigungsminister
[02:39.000 --> 02:45.000]  am Donnerstag in der Aktuellen Stunde auch dazu eine entsprechende Erklärung abgeben wird,
