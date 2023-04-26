From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotube
Date: Wed, 26 Apr 2023 06:08:42 +0000
Message-ID: <200120.c1522839344@nixpkgs.nixlore.dev>
In-Reply-To: <200120@nixpkgs.nixlore.dev>
References: <200120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200120#issuecomment-1522839344
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for me it crashes when trying to play something:
```
$> result/bin/spotube
AudioPlayers: Not all elements could be created.

(spotube:789888): GStreamer-CRITICAL **: 08:05:44.866: gst_element_query_duration: assertion 'GST_IS_ELEMENT (element)' failed
AudioPlayers: Could not query current duration.
flutter: GSettings schema org.gnome.desktop.wm.preferences not installed

** (spotube:789888): CRITICAL **: 08:05:46.922: void synchronize_lock_states_loop_body(gpointer, gpointer, gpointer): assertion 'self->caps_lock_state_logic_inferrence != kStateLogicUndecided' failed

** (spotube:789888): CRITICAL **: 08:05:49.687: void synchronize_lock_states_loop_body(gpointer, gpointer, gpointer): assertion 'self->caps_lock_state_logic_inferrence != kStateLogicUndecided' failed
flutter: GSettings schema org.gnome.desktop.wm.preferences not installed
flutter: GSettings schema org.gnome.desktop.wm.preferences not installed
flutter: GSettings schema org.gnome.desktop.wm.preferences not installed
flutter: GSettings schema org.gnome.desktop.wm.preferences not installed
flutter: GSettings schema org.gnome.desktop.wm.preferences not installed
flutter: GSettings schema org.gnome.desktop.wm.preferences not installed

(spotube:789888): GStreamer-CRITICAL **: 08:06:11.585: gst_element_set_state: assertion 'GST_IS_ELEMENT (element)' failed
AudioPlayers: Unable to set the pipeline to the paused state.

(spotube:789888): GStreamer-CRITICAL **: 08:06:11.585: gst_element_query_duration: assertion 'GST_IS_ELEMENT (element)' failed
AudioPlayers: Could not query current duration.

(spotube:789888): GStreamer-CRITICAL **: 08:06:11.615: gst_element_query_duration: assertion 'GST_IS_ELEMENT (element)' failed
AudioPlayers: Could not query current duration.

(spotube:789888): GStreamer-CRITICAL **: 08:06:14.550: gst_element_query_duration: assertion 'GST_IS_ELEMENT (element)' failed
AudioPlayers: Could not query current duration.

(spotube:789888): GStreamer-CRITICAL **: 08:06:14.580: gst_element_query_duration: assertion 'GST_IS_ELEMENT (element)' failed
AudioPlayers: Could not query current duration.

(spotube:789888): GStreamer-CRITICAL **: 08:06:14.580: gst_element_set_state: assertion 'GST_IS_ELEMENT (element)' failed

(spotube:789888): GLib-GObject-CRITICAL **: 08:06:14.581: g_object_set: assertion 'G_IS_OBJECT (object)' failed
fish: Job 1, 'result/bin/spotube' terminated by signal SIGSEGV (Address boundary error)
```
